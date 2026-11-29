import SceneKit
import UIKit

/// Soft HT SoftBlanketFitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketFitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRCBlooms(on: root)
        addHRCStems(on: root)
        addHRCLeaves(on: root)
        addHRCBees(on: root)
        addHRCDew(on: root)
        addHRCGrass(on: root)
        addHRCButterfly(on: root)
        addHRCStone(on: root)
        addHRCSoil(on: root)
        addHRCCloth(on: root)
        addHRCBase(on: root)
        addHRCShadow(on: root)
        polishSoftBlanketFitMossCrestMaterials(on: root)
    }

    private static func addHRCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketFitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRCStems(on root: SCNNode) {
        if root.childNode(withName: "htHRCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketFitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketFitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRCBees(on root: SCNNode) {
        if root.childNode(withName: "htHRCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketFitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRCDew(on root: SCNNode) {
        if root.childNode(withName: "htHRCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketFitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketFitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketFitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRCStone(on root: SCNNode) {
        if root.childNode(withName: "htHRCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketFitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketFitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketFitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRCBase(on root: SCNNode) {
        if root.childNode(withName: "htHRCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketFitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketFitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketFitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
