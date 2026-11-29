import SceneKit
import UIKit

/// Soft HT SoftBatteryBankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatteryBankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBXBlooms(on: root)
        addEBXStems(on: root)
        addEBXLeaves(on: root)
        addEBXBees(on: root)
        addEBXDew(on: root)
        addEBXGrass(on: root)
        addEBXButterfly(on: root)
        addEBXStone(on: root)
        addEBXSoil(on: root)
        addEBXCloth(on: root)
        addEBXBase(on: root)
        addEBXShadow(on: root)
        polishSoftBatteryBankMossCrestMaterials(on: root)
    }

    private static func addEBXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatteryBankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBXStems(on root: SCNNode) {
        if root.childNode(withName: "htEBXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatteryBankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatteryBankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBXBees(on root: SCNNode) {
        if root.childNode(withName: "htEBXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatteryBankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBXDew(on root: SCNNode) {
        if root.childNode(withName: "htEBXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatteryBankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatteryBankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatteryBankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBXStone(on root: SCNNode) {
        if root.childNode(withName: "htEBXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatteryBankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBatteryBankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBatteryBankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBXBase(on root: SCNNode) {
        if root.childNode(withName: "htEBXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBatteryBankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBatteryBankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatteryBankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
