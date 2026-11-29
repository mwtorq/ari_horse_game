import SceneKit
import UIKit

/// Soft HT SoftSeatFoamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeatFoamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXXBlooms(on: root)
        addAXXStems(on: root)
        addAXXLeaves(on: root)
        addAXXBees(on: root)
        addAXXDew(on: root)
        addAXXGrass(on: root)
        addAXXButterfly(on: root)
        addAXXStone(on: root)
        addAXXSoil(on: root)
        addAXXCloth(on: root)
        addAXXBase(on: root)
        addAXXShadow(on: root)
        polishSoftSeatFoamMossCrestMaterials(on: root)
    }

    private static func addAXXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeatFoamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXXStems(on root: SCNNode) {
        if root.childNode(withName: "htAXXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeatFoamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeatFoamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXXBees(on root: SCNNode) {
        if root.childNode(withName: "htAXXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeatFoamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXXDew(on root: SCNNode) {
        if root.childNode(withName: "htAXXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeatFoamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeatFoamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeatFoamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXXStone(on root: SCNNode) {
        if root.childNode(withName: "htAXXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeatFoamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSeatFoamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSeatFoamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXXBase(on root: SCNNode) {
        if root.childNode(withName: "htAXXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSeatFoamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSeatFoamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeatFoamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
