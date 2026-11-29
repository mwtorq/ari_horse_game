import SceneKit
import UIKit

/// Soft HT SoftEmmerRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmmerRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADXBlooms(on: root)
        addADXStems(on: root)
        addADXLeaves(on: root)
        addADXBees(on: root)
        addADXDew(on: root)
        addADXGrass(on: root)
        addADXButterfly(on: root)
        addADXStone(on: root)
        addADXSoil(on: root)
        addADXCloth(on: root)
        addADXBase(on: root)
        addADXShadow(on: root)
        polishSoftEmmerRowMossCrestMaterials(on: root)
    }

    private static func addADXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmmerRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADXStems(on root: SCNNode) {
        if root.childNode(withName: "htADXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmmerRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmmerRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADXBees(on root: SCNNode) {
        if root.childNode(withName: "htADXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmmerRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADXDew(on root: SCNNode) {
        if root.childNode(withName: "htADXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmmerRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADXGrass(on root: SCNNode) {
        if root.childNode(withName: "htADXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmmerRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmmerRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADXStone(on root: SCNNode) {
        if root.childNode(withName: "htADXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmmerRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADXSoil(on root: SCNNode) {
        if root.childNode(withName: "htADXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmmerRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADXCloth(on root: SCNNode) {
        if root.childNode(withName: "htADXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmmerRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADXBase(on root: SCNNode) {
        if root.childNode(withName: "htADXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmmerRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADXShadow(on root: SCNNode) {
        if root.childNode(withName: "htADXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmmerRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmmerRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
