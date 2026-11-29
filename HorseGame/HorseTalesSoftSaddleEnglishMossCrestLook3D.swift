import SceneKit
import UIKit

/// Soft HT SoftSaddleEnglishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleEnglishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJTBlooms(on: root)
        addFJTStems(on: root)
        addFJTLeaves(on: root)
        addFJTBees(on: root)
        addFJTDew(on: root)
        addFJTGrass(on: root)
        addFJTButterfly(on: root)
        addFJTStone(on: root)
        addFJTSoil(on: root)
        addFJTCloth(on: root)
        addFJTBase(on: root)
        addFJTShadow(on: root)
        polishSoftSaddleEnglishMossCrestMaterials(on: root)
    }

    private static func addFJTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleEnglishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJTStems(on root: SCNNode) {
        if root.childNode(withName: "htFJTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleEnglishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleEnglishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJTBees(on root: SCNNode) {
        if root.childNode(withName: "htFJTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleEnglishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJTDew(on root: SCNNode) {
        if root.childNode(withName: "htFJTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleEnglishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleEnglishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleEnglishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJTStone(on root: SCNNode) {
        if root.childNode(withName: "htFJTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleEnglishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleEnglishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleEnglishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJTBase(on root: SCNNode) {
        if root.childNode(withName: "htFJTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleEnglishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleEnglishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleEnglishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
