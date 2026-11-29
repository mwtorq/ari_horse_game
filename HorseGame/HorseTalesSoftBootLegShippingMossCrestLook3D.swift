import SceneKit
import UIKit

/// Soft HT SoftBootLegShippingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegShippingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTCBlooms(on: root)
        addHTCStems(on: root)
        addHTCLeaves(on: root)
        addHTCBees(on: root)
        addHTCDew(on: root)
        addHTCGrass(on: root)
        addHTCButterfly(on: root)
        addHTCStone(on: root)
        addHTCSoil(on: root)
        addHTCCloth(on: root)
        addHTCBase(on: root)
        addHTCShadow(on: root)
        polishSoftBootLegShippingMossCrestMaterials(on: root)
    }

    private static func addHTCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegShippingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTCStems(on root: SCNNode) {
        if root.childNode(withName: "htHTCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegShippingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegShippingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTCBees(on root: SCNNode) {
        if root.childNode(withName: "htHTCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegShippingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTCDew(on root: SCNNode) {
        if root.childNode(withName: "htHTCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegShippingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegShippingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegShippingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTCStone(on root: SCNNode) {
        if root.childNode(withName: "htHTCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegShippingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegShippingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegShippingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTCBase(on root: SCNNode) {
        if root.childNode(withName: "htHTCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegShippingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegShippingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegShippingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
