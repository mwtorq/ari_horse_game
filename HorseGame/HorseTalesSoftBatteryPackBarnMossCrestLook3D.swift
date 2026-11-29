import SceneKit
import UIKit

/// Soft HT SoftBatteryPackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatteryPackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVVBlooms(on: root)
        addFVVStems(on: root)
        addFVVLeaves(on: root)
        addFVVBees(on: root)
        addFVVDew(on: root)
        addFVVGrass(on: root)
        addFVVButterfly(on: root)
        addFVVStone(on: root)
        addFVVSoil(on: root)
        addFVVCloth(on: root)
        addFVVBase(on: root)
        addFVVShadow(on: root)
        polishSoftBatteryPackBarnMossCrestMaterials(on: root)
    }

    private static func addFVVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatteryPackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVVStems(on root: SCNNode) {
        if root.childNode(withName: "htFVVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatteryPackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatteryPackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVVBees(on root: SCNNode) {
        if root.childNode(withName: "htFVVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatteryPackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVVDew(on root: SCNNode) {
        if root.childNode(withName: "htFVVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatteryPackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatteryPackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatteryPackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVVStone(on root: SCNNode) {
        if root.childNode(withName: "htFVVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatteryPackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBatteryPackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBatteryPackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVVBase(on root: SCNNode) {
        if root.childNode(withName: "htFVVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBatteryPackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBatteryPackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatteryPackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
