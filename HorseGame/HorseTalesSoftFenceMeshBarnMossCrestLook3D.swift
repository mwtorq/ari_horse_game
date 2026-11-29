import SceneKit
import UIKit

/// Soft HT SoftFenceMeshBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceMeshBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXJBlooms(on: root)
        addFXJStems(on: root)
        addFXJLeaves(on: root)
        addFXJBees(on: root)
        addFXJDew(on: root)
        addFXJGrass(on: root)
        addFXJButterfly(on: root)
        addFXJStone(on: root)
        addFXJSoil(on: root)
        addFXJCloth(on: root)
        addFXJBase(on: root)
        addFXJShadow(on: root)
        polishSoftFenceMeshBarnMossCrestMaterials(on: root)
    }

    private static func addFXJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceMeshBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXJStems(on root: SCNNode) {
        if root.childNode(withName: "htFXJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceMeshBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceMeshBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXJBees(on root: SCNNode) {
        if root.childNode(withName: "htFXJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceMeshBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXJDew(on root: SCNNode) {
        if root.childNode(withName: "htFXJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceMeshBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceMeshBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceMeshBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXJStone(on root: SCNNode) {
        if root.childNode(withName: "htFXJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceMeshBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceMeshBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceMeshBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXJBase(on root: SCNNode) {
        if root.childNode(withName: "htFXJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceMeshBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceMeshBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceMeshBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
