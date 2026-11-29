import SceneKit
import UIKit

/// Soft HT SoftArenaLetterSMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterSMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNABlooms(on: root)
        addFNAStems(on: root)
        addFNALeaves(on: root)
        addFNABees(on: root)
        addFNADew(on: root)
        addFNAGrass(on: root)
        addFNAButterfly(on: root)
        addFNAStone(on: root)
        addFNASoil(on: root)
        addFNACloth(on: root)
        addFNABase(on: root)
        addFNAShadow(on: root)
        polishSoftArenaLetterSMossCrestMaterials(on: root)
    }

    private static func addFNABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterSMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNAStems(on root: SCNNode) {
        if root.childNode(withName: "htFNAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterSMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterSMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNABees(on root: SCNNode) {
        if root.childNode(withName: "htFNABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterSMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNADew(on root: SCNNode) {
        if root.childNode(withName: "htFNADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterSMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterSMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterSMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNAStone(on root: SCNNode) {
        if root.childNode(withName: "htFNAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterSMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNASoil(on root: SCNNode) {
        if root.childNode(withName: "htFNASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softArenaLetterSMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNACloth(on root: SCNNode) {
        if root.childNode(withName: "htFNACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softArenaLetterSMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNABase(on root: SCNNode) {
        if root.childNode(withName: "htFNABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softArenaLetterSMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softArenaLetterSMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterSMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
