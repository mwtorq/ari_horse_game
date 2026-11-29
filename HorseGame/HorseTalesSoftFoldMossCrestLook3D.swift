import SceneKit
import UIKit

/// Soft HT SoftFoldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCyeBlooms(on: root)
        addCyeStems(on: root)
        addCyeLeaves(on: root)
        addCyeBees(on: root)
        addCyeDew(on: root)
        addCyeGrass(on: root)
        addCyeButterfly(on: root)
        addCyeStone(on: root)
        addCyeSoil(on: root)
        addCyeCloth(on: root)
        addCyeBase(on: root)
        addCyeShadow(on: root)
        polishSoftFoldMossCrestMaterials(on: root)
    }

    private static func addCyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCyeStems(on root: SCNNode) {
        if root.childNode(withName: "htCyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCyeBees(on root: SCNNode) {
        if root.childNode(withName: "htCyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCyeDew(on root: SCNNode) {
        if root.childNode(withName: "htCyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htCyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCyeStone(on root: SCNNode) {
        if root.childNode(withName: "htCyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htCyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htCyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCyeBase(on root: SCNNode) {
        if root.childNode(withName: "htCyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htCyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyeShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
