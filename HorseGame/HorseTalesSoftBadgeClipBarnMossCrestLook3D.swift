import SceneKit
import UIKit

/// Soft HT SoftBadgeClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNCBlooms(on: root)
        addJNCStems(on: root)
        addJNCLeaves(on: root)
        addJNCBees(on: root)
        addJNCDew(on: root)
        addJNCGrass(on: root)
        addJNCButterfly(on: root)
        addJNCStone(on: root)
        addJNCSoil(on: root)
        addJNCCloth(on: root)
        addJNCBase(on: root)
        addJNCShadow(on: root)
        polishSoftBadgeClipBarnMossCrestMaterials(on: root)
    }

    private static func addJNCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNCStems(on root: SCNNode) {
        if root.childNode(withName: "htJNCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNCBees(on root: SCNNode) {
        if root.childNode(withName: "htJNCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNCDew(on root: SCNNode) {
        if root.childNode(withName: "htJNCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNCStone(on root: SCNNode) {
        if root.childNode(withName: "htJNCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNCBase(on root: SCNNode) {
        if root.childNode(withName: "htJNCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
