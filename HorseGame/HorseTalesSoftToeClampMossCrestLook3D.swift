import SceneKit
import UIKit

/// Soft HT SoftToeClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToeClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGTBlooms(on: root)
        addEGTStems(on: root)
        addEGTLeaves(on: root)
        addEGTBees(on: root)
        addEGTDew(on: root)
        addEGTGrass(on: root)
        addEGTButterfly(on: root)
        addEGTStone(on: root)
        addEGTSoil(on: root)
        addEGTCloth(on: root)
        addEGTBase(on: root)
        addEGTShadow(on: root)
        polishSoftToeClampMossCrestMaterials(on: root)
    }

    private static func addEGTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softToeClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGTStems(on root: SCNNode) {
        if root.childNode(withName: "htEGTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softToeClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softToeClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGTBees(on root: SCNNode) {
        if root.childNode(withName: "htEGTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softToeClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGTDew(on root: SCNNode) {
        if root.childNode(withName: "htEGTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softToeClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softToeClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softToeClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGTStone(on root: SCNNode) {
        if root.childNode(withName: "htEGTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softToeClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softToeClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softToeClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGTBase(on root: SCNNode) {
        if root.childNode(withName: "htEGTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softToeClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softToeClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToeClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
