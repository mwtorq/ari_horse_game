import SceneKit
import UIKit

/// Soft HT SoftCornerClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornerClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUTBlooms(on: root)
        addCUTStems(on: root)
        addCUTLeaves(on: root)
        addCUTBees(on: root)
        addCUTDew(on: root)
        addCUTGrass(on: root)
        addCUTButterfly(on: root)
        addCUTStone(on: root)
        addCUTSoil(on: root)
        addCUTCloth(on: root)
        addCUTBase(on: root)
        addCUTShadow(on: root)
        polishSoftCornerClampMossCrestMaterials(on: root)
    }

    private static func addCUTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornerClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUTStems(on root: SCNNode) {
        if root.childNode(withName: "htCUTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornerClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornerClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUTBees(on root: SCNNode) {
        if root.childNode(withName: "htCUTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornerClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUTDew(on root: SCNNode) {
        if root.childNode(withName: "htCUTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornerClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornerClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornerClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUTStone(on root: SCNNode) {
        if root.childNode(withName: "htCUTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornerClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCornerClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCornerClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUTBase(on root: SCNNode) {
        if root.childNode(withName: "htCUTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCornerClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCornerClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornerClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
