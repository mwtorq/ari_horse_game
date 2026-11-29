import SceneKit
import UIKit

/// Soft HT SoftBobcatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobcatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addViqBlooms(on: root)
        addViqStems(on: root)
        addViqLeaves(on: root)
        addViqBees(on: root)
        addViqDew(on: root)
        addViqGrass(on: root)
        addViqButterfly(on: root)
        addViqStone(on: root)
        addViqSoil(on: root)
        addViqCloth(on: root)
        addViqBase(on: root)
        addViqShadow(on: root)
        polishSoftBobcatMossCrestMaterials(on: root)
    }

    private static func addViqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htViqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobcatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addViqStems(on root: SCNNode) {
        if root.childNode(withName: "htViqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobcatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addViqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htViqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobcatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addViqBees(on root: SCNNode) {
        if root.childNode(withName: "htViqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobcatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addViqDew(on root: SCNNode) {
        if root.childNode(withName: "htViqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobcatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addViqGrass(on root: SCNNode) {
        if root.childNode(withName: "htViqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobcatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addViqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htViqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobcatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addViqStone(on root: SCNNode) {
        if root.childNode(withName: "htViqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobcatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addViqSoil(on root: SCNNode) {
        if root.childNode(withName: "htViqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobcatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addViqCloth(on root: SCNNode) {
        if root.childNode(withName: "htViqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobcatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addViqBase(on root: SCNNode) {
        if root.childNode(withName: "htViqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobcatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addViqShadow(on root: SCNNode) {
        if root.childNode(withName: "htViqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobcatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobcatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
