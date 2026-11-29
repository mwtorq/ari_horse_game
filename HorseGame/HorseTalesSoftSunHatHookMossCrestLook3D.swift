import SceneKit
import UIKit

/// Soft HT SoftSunHatHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunHatHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTKBlooms(on: root)
        addDTKStems(on: root)
        addDTKLeaves(on: root)
        addDTKBees(on: root)
        addDTKDew(on: root)
        addDTKGrass(on: root)
        addDTKButterfly(on: root)
        addDTKStone(on: root)
        addDTKSoil(on: root)
        addDTKCloth(on: root)
        addDTKBase(on: root)
        addDTKShadow(on: root)
        polishSoftSunHatHookMossCrestMaterials(on: root)
    }

    private static func addDTKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunHatHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTKStems(on root: SCNNode) {
        if root.childNode(withName: "htDTKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunHatHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunHatHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTKBees(on root: SCNNode) {
        if root.childNode(withName: "htDTKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunHatHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTKDew(on root: SCNNode) {
        if root.childNode(withName: "htDTKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunHatHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunHatHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunHatHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTKStone(on root: SCNNode) {
        if root.childNode(withName: "htDTKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunHatHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSunHatHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSunHatHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTKBase(on root: SCNNode) {
        if root.childNode(withName: "htDTKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSunHatHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSunHatHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunHatHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
