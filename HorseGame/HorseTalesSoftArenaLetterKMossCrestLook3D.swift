import SceneKit
import UIKit

/// Soft HT SoftArenaLetterKMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterKMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMWBlooms(on: root)
        addFMWStems(on: root)
        addFMWLeaves(on: root)
        addFMWBees(on: root)
        addFMWDew(on: root)
        addFMWGrass(on: root)
        addFMWButterfly(on: root)
        addFMWStone(on: root)
        addFMWSoil(on: root)
        addFMWCloth(on: root)
        addFMWBase(on: root)
        addFMWShadow(on: root)
        polishSoftArenaLetterKMossCrestMaterials(on: root)
    }

    private static func addFMWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterKMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMWStems(on root: SCNNode) {
        if root.childNode(withName: "htFMWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterKMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterKMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMWBees(on root: SCNNode) {
        if root.childNode(withName: "htFMWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterKMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMWDew(on root: SCNNode) {
        if root.childNode(withName: "htFMWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterKMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterKMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterKMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMWStone(on root: SCNNode) {
        if root.childNode(withName: "htFMWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterKMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArenaLetterKMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArenaLetterKMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMWBase(on root: SCNNode) {
        if root.childNode(withName: "htFMWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArenaLetterKMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArenaLetterKMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterKMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
