import SceneKit
import UIKit

/// Soft HT SoftBandFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMOBlooms(on: root)
        addKMOStems(on: root)
        addKMOLeaves(on: root)
        addKMOBees(on: root)
        addKMODew(on: root)
        addKMOGrass(on: root)
        addKMOButterfly(on: root)
        addKMOStone(on: root)
        addKMOSoil(on: root)
        addKMOCloth(on: root)
        addKMOBase(on: root)
        addKMOShadow(on: root)
        polishSoftBandFitBarnMossCrestMaterials(on: root)
    }

    private static func addKMOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMOStems(on root: SCNNode) {
        if root.childNode(withName: "htKMOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMOBees(on root: SCNNode) {
        if root.childNode(withName: "htKMOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMODew(on root: SCNNode) {
        if root.childNode(withName: "htKMODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMOStone(on root: SCNNode) {
        if root.childNode(withName: "htKMOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMOBase(on root: SCNNode) {
        if root.childNode(withName: "htKMOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
