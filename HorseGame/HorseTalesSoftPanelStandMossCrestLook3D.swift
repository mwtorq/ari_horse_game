import SceneKit
import UIKit

/// Soft HT SoftPanelStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPanelStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEROBlooms(on: root)
        addEROStems(on: root)
        addEROLeaves(on: root)
        addEROBees(on: root)
        addERODew(on: root)
        addEROGrass(on: root)
        addEROButterfly(on: root)
        addEROStone(on: root)
        addEROSoil(on: root)
        addEROCloth(on: root)
        addEROBase(on: root)
        addEROShadow(on: root)
        polishSoftPanelStandMossCrestMaterials(on: root)
    }

    private static func addEROBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEROBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEROBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPanelStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEROStems(on root: SCNNode) {
        if root.childNode(withName: "htEROStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEROStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPanelStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEROLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEROLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEROLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPanelStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEROBees(on root: SCNNode) {
        if root.childNode(withName: "htEROBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEROBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPanelStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERODew(on root: SCNNode) {
        if root.childNode(withName: "htERODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPanelStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEROGrass(on root: SCNNode) {
        if root.childNode(withName: "htEROGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEROGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPanelStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEROButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEROButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEROButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPanelStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEROStone(on root: SCNNode) {
        if root.childNode(withName: "htEROStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEROStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPanelStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEROSoil(on root: SCNNode) {
        if root.childNode(withName: "htEROSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEROSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPanelStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEROCloth(on root: SCNNode) {
        if root.childNode(withName: "htEROCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEROCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPanelStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEROBase(on root: SCNNode) {
        if root.childNode(withName: "htEROBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEROBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPanelStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEROShadow(on root: SCNNode) {
        if root.childNode(withName: "htEROShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEROShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPanelStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPanelStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
