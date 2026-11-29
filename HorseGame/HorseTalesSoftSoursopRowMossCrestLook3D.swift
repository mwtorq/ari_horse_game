import SceneKit
import UIKit

/// Soft HT SoftSoursopRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoursopRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANJBlooms(on: root)
        addANJStems(on: root)
        addANJLeaves(on: root)
        addANJBees(on: root)
        addANJDew(on: root)
        addANJGrass(on: root)
        addANJButterfly(on: root)
        addANJStone(on: root)
        addANJSoil(on: root)
        addANJCloth(on: root)
        addANJBase(on: root)
        addANJShadow(on: root)
        polishSoftSoursopRowMossCrestMaterials(on: root)
    }

    private static func addANJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoursopRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANJStems(on root: SCNNode) {
        if root.childNode(withName: "htANJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoursopRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoursopRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANJBees(on root: SCNNode) {
        if root.childNode(withName: "htANJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoursopRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANJDew(on root: SCNNode) {
        if root.childNode(withName: "htANJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoursopRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANJGrass(on root: SCNNode) {
        if root.childNode(withName: "htANJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoursopRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoursopRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANJStone(on root: SCNNode) {
        if root.childNode(withName: "htANJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoursopRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANJSoil(on root: SCNNode) {
        if root.childNode(withName: "htANJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoursopRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANJCloth(on root: SCNNode) {
        if root.childNode(withName: "htANJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoursopRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANJBase(on root: SCNNode) {
        if root.childNode(withName: "htANJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoursopRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANJShadow(on root: SCNNode) {
        if root.childNode(withName: "htANJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoursopRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoursopRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
