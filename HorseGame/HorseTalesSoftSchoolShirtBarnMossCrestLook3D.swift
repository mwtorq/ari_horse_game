import SceneKit
import UIKit

/// Soft HT SoftSchoolShirtBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSchoolShirtBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLABlooms(on: root)
        addFLAStems(on: root)
        addFLALeaves(on: root)
        addFLABees(on: root)
        addFLADew(on: root)
        addFLAGrass(on: root)
        addFLAButterfly(on: root)
        addFLAStone(on: root)
        addFLASoil(on: root)
        addFLACloth(on: root)
        addFLABase(on: root)
        addFLAShadow(on: root)
        polishSoftSchoolShirtBarnMossCrestMaterials(on: root)
    }

    private static func addFLABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSchoolShirtBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLAStems(on root: SCNNode) {
        if root.childNode(withName: "htFLAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSchoolShirtBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSchoolShirtBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLABees(on root: SCNNode) {
        if root.childNode(withName: "htFLABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSchoolShirtBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLADew(on root: SCNNode) {
        if root.childNode(withName: "htFLADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSchoolShirtBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSchoolShirtBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSchoolShirtBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLAStone(on root: SCNNode) {
        if root.childNode(withName: "htFLAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSchoolShirtBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLASoil(on root: SCNNode) {
        if root.childNode(withName: "htFLASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSchoolShirtBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLACloth(on root: SCNNode) {
        if root.childNode(withName: "htFLACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSchoolShirtBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLABase(on root: SCNNode) {
        if root.childNode(withName: "htFLABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSchoolShirtBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSchoolShirtBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSchoolShirtBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
