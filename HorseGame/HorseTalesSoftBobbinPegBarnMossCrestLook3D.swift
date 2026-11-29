import SceneKit
import UIKit

/// Soft HT SoftBobbinPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEABlooms(on: root)
        addKEAStems(on: root)
        addKEALeaves(on: root)
        addKEABees(on: root)
        addKEADew(on: root)
        addKEAGrass(on: root)
        addKEAButterfly(on: root)
        addKEAStone(on: root)
        addKEASoil(on: root)
        addKEACloth(on: root)
        addKEABase(on: root)
        addKEAShadow(on: root)
        polishSoftBobbinPegBarnMossCrestMaterials(on: root)
    }

    private static func addKEABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEAStems(on root: SCNNode) {
        if root.childNode(withName: "htKEAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEABees(on root: SCNNode) {
        if root.childNode(withName: "htKEABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEADew(on root: SCNNode) {
        if root.childNode(withName: "htKEADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEAStone(on root: SCNNode) {
        if root.childNode(withName: "htKEAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEASoil(on root: SCNNode) {
        if root.childNode(withName: "htKEASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEACloth(on root: SCNNode) {
        if root.childNode(withName: "htKEACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEABase(on root: SCNNode) {
        if root.childNode(withName: "htKEABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
