import SceneKit
import UIKit

/// Soft HT SoftBadgeSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMOBlooms(on: root)
        addJMOStems(on: root)
        addJMOLeaves(on: root)
        addJMOBees(on: root)
        addJMODew(on: root)
        addJMOGrass(on: root)
        addJMOButterfly(on: root)
        addJMOStone(on: root)
        addJMOSoil(on: root)
        addJMOCloth(on: root)
        addJMOBase(on: root)
        addJMOShadow(on: root)
        polishSoftBadgeSprayMossCrestMaterials(on: root)
    }

    private static func addJMOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMOStems(on root: SCNNode) {
        if root.childNode(withName: "htJMOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMOBees(on root: SCNNode) {
        if root.childNode(withName: "htJMOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMODew(on root: SCNNode) {
        if root.childNode(withName: "htJMODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMOStone(on root: SCNNode) {
        if root.childNode(withName: "htJMOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMOBase(on root: SCNNode) {
        if root.childNode(withName: "htJMOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
