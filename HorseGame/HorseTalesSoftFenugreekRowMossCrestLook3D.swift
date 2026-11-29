import SceneKit
import UIKit

/// Soft HT SoftFenugreekRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenugreekRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFZBlooms(on: root)
        addAFZStems(on: root)
        addAFZLeaves(on: root)
        addAFZBees(on: root)
        addAFZDew(on: root)
        addAFZGrass(on: root)
        addAFZButterfly(on: root)
        addAFZStone(on: root)
        addAFZSoil(on: root)
        addAFZCloth(on: root)
        addAFZBase(on: root)
        addAFZShadow(on: root)
        polishSoftFenugreekRowMossCrestMaterials(on: root)
    }

    private static func addAFZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenugreekRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFZStems(on root: SCNNode) {
        if root.childNode(withName: "htAFZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenugreekRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenugreekRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFZBees(on root: SCNNode) {
        if root.childNode(withName: "htAFZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenugreekRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFZDew(on root: SCNNode) {
        if root.childNode(withName: "htAFZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenugreekRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenugreekRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenugreekRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFZStone(on root: SCNNode) {
        if root.childNode(withName: "htAFZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenugreekRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenugreekRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenugreekRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFZBase(on root: SCNNode) {
        if root.childNode(withName: "htAFZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenugreekRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenugreekRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenugreekRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
