import SceneKit
import UIKit

/// Soft HT SoftBatteryTenderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatteryTenderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDLBlooms(on: root)
        addEDLStems(on: root)
        addEDLLeaves(on: root)
        addEDLBees(on: root)
        addEDLDew(on: root)
        addEDLGrass(on: root)
        addEDLButterfly(on: root)
        addEDLStone(on: root)
        addEDLSoil(on: root)
        addEDLCloth(on: root)
        addEDLBase(on: root)
        addEDLShadow(on: root)
        polishSoftBatteryTenderMossCrestMaterials(on: root)
    }

    private static func addEDLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatteryTenderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDLStems(on root: SCNNode) {
        if root.childNode(withName: "htEDLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatteryTenderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatteryTenderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDLBees(on root: SCNNode) {
        if root.childNode(withName: "htEDLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatteryTenderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDLDew(on root: SCNNode) {
        if root.childNode(withName: "htEDLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatteryTenderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatteryTenderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatteryTenderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDLStone(on root: SCNNode) {
        if root.childNode(withName: "htEDLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatteryTenderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBatteryTenderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBatteryTenderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDLBase(on root: SCNNode) {
        if root.childNode(withName: "htEDLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBatteryTenderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBatteryTenderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatteryTenderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
