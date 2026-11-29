import SceneKit
import UIKit

/// Soft HT SoftUmbrellaHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUmbrellaHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZOBlooms(on: root)
        addDZOStems(on: root)
        addDZOLeaves(on: root)
        addDZOBees(on: root)
        addDZODew(on: root)
        addDZOGrass(on: root)
        addDZOButterfly(on: root)
        addDZOStone(on: root)
        addDZOSoil(on: root)
        addDZOCloth(on: root)
        addDZOBase(on: root)
        addDZOShadow(on: root)
        polishSoftUmbrellaHookMossCrestMaterials(on: root)
    }

    private static func addDZOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softUmbrellaHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZOStems(on root: SCNNode) {
        if root.childNode(withName: "htDZOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softUmbrellaHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softUmbrellaHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZOBees(on root: SCNNode) {
        if root.childNode(withName: "htDZOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softUmbrellaHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZODew(on root: SCNNode) {
        if root.childNode(withName: "htDZODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softUmbrellaHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softUmbrellaHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softUmbrellaHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZOStone(on root: SCNNode) {
        if root.childNode(withName: "htDZOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softUmbrellaHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUmbrellaHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUmbrellaHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZOBase(on root: SCNNode) {
        if root.childNode(withName: "htDZOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUmbrellaHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUmbrellaHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUmbrellaHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
