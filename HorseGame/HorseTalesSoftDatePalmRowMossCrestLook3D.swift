import SceneKit
import UIKit

/// Soft HT SoftDatePalmRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDatePalmRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMZBlooms(on: root)
        addAMZStems(on: root)
        addAMZLeaves(on: root)
        addAMZBees(on: root)
        addAMZDew(on: root)
        addAMZGrass(on: root)
        addAMZButterfly(on: root)
        addAMZStone(on: root)
        addAMZSoil(on: root)
        addAMZCloth(on: root)
        addAMZBase(on: root)
        addAMZShadow(on: root)
        polishSoftDatePalmRowMossCrestMaterials(on: root)
    }

    private static func addAMZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDatePalmRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMZStems(on root: SCNNode) {
        if root.childNode(withName: "htAMZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDatePalmRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDatePalmRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMZBees(on root: SCNNode) {
        if root.childNode(withName: "htAMZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDatePalmRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMZDew(on root: SCNNode) {
        if root.childNode(withName: "htAMZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDatePalmRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDatePalmRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDatePalmRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMZStone(on root: SCNNode) {
        if root.childNode(withName: "htAMZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDatePalmRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDatePalmRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDatePalmRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMZBase(on root: SCNNode) {
        if root.childNode(withName: "htAMZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDatePalmRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMZShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDatePalmRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDatePalmRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
