import SceneKit
import UIKit

/// Soft HT SoftMirrasolCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMirrasolCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMrrBlooms(on: root)
        addMrrStems(on: root)
        addMrrLeaves(on: root)
        addMrrBees(on: root)
        addMrrDew(on: root)
        addMrrGrass(on: root)
        addMrrButterfly(on: root)
        addMrrStone(on: root)
        addMrrSoil(on: root)
        addMrrCloth(on: root)
        addMrrBase(on: root)
        addMrrShadow(on: root)
        polishSoftMirrasolCrestMaterials(on: root)
    }

    private static func addMrrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMrrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMirrasolCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrrStems(on root: SCNNode) {
        if root.childNode(withName: "htMrrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMirrasolCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMrrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMrrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMirrasolCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMrrBees(on root: SCNNode) {
        if root.childNode(withName: "htMrrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMirrasolCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrrDew(on root: SCNNode) {
        if root.childNode(withName: "htMrrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMirrasolCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMrrGrass(on root: SCNNode) {
        if root.childNode(withName: "htMrrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMirrasolCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMrrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMrrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMirrasolCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrrStone(on root: SCNNode) {
        if root.childNode(withName: "htMrrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMirrasolCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMrrSoil(on root: SCNNode) {
        if root.childNode(withName: "htMrrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMirrasolCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrrCloth(on root: SCNNode) {
        if root.childNode(withName: "htMrrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMirrasolCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrrBase(on root: SCNNode) {
        if root.childNode(withName: "htMrrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMirrasolCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrrShadow(on root: SCNNode) {
        if root.childNode(withName: "htMrrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMirrasolCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMirrasolCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
