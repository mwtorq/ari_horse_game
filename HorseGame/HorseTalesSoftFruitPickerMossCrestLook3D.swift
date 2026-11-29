import SceneKit
import UIKit

/// Soft HT SoftFruitPickerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFruitPickerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPSBlooms(on: root)
        addDPSStems(on: root)
        addDPSLeaves(on: root)
        addDPSBees(on: root)
        addDPSDew(on: root)
        addDPSGrass(on: root)
        addDPSButterfly(on: root)
        addDPSStone(on: root)
        addDPSSoil(on: root)
        addDPSCloth(on: root)
        addDPSBase(on: root)
        addDPSShadow(on: root)
        polishSoftFruitPickerMossCrestMaterials(on: root)
    }

    private static func addDPSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFruitPickerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPSStems(on root: SCNNode) {
        if root.childNode(withName: "htDPSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFruitPickerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFruitPickerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPSBees(on root: SCNNode) {
        if root.childNode(withName: "htDPSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFruitPickerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPSDew(on root: SCNNode) {
        if root.childNode(withName: "htDPSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFruitPickerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFruitPickerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFruitPickerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPSStone(on root: SCNNode) {
        if root.childNode(withName: "htDPSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFruitPickerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFruitPickerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFruitPickerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPSBase(on root: SCNNode) {
        if root.childNode(withName: "htDPSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFruitPickerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFruitPickerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFruitPickerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
