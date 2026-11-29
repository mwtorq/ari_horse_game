import SceneKit
import UIKit

/// Soft HT SoftBarnSmokeAlarmMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnSmokeAlarmMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPLBlooms(on: root)
        addGPLStems(on: root)
        addGPLLeaves(on: root)
        addGPLBees(on: root)
        addGPLDew(on: root)
        addGPLGrass(on: root)
        addGPLButterfly(on: root)
        addGPLStone(on: root)
        addGPLSoil(on: root)
        addGPLCloth(on: root)
        addGPLBase(on: root)
        addGPLShadow(on: root)
        polishSoftBarnSmokeAlarmMossCrestMaterials(on: root)
    }

    private static func addGPLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnSmokeAlarmMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPLStems(on root: SCNNode) {
        if root.childNode(withName: "htGPLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnSmokeAlarmMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnSmokeAlarmMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPLBees(on root: SCNNode) {
        if root.childNode(withName: "htGPLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnSmokeAlarmMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPLDew(on root: SCNNode) {
        if root.childNode(withName: "htGPLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnSmokeAlarmMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnSmokeAlarmMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnSmokeAlarmMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPLStone(on root: SCNNode) {
        if root.childNode(withName: "htGPLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnSmokeAlarmMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnSmokeAlarmMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnSmokeAlarmMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPLBase(on root: SCNNode) {
        if root.childNode(withName: "htGPLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnSmokeAlarmMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnSmokeAlarmMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnSmokeAlarmMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
