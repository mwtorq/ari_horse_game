import SceneKit
import UIKit

/// Soft HT SoftBuckleFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPABlooms(on: root)
        addKPAStems(on: root)
        addKPALeaves(on: root)
        addKPABees(on: root)
        addKPADew(on: root)
        addKPAGrass(on: root)
        addKPAButterfly(on: root)
        addKPAStone(on: root)
        addKPASoil(on: root)
        addKPACloth(on: root)
        addKPABase(on: root)
        addKPAShadow(on: root)
        polishSoftBuckleFitBarnMossCrestMaterials(on: root)
    }

    private static func addKPABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPAStems(on root: SCNNode) {
        if root.childNode(withName: "htKPAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPABees(on root: SCNNode) {
        if root.childNode(withName: "htKPABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPADew(on root: SCNNode) {
        if root.childNode(withName: "htKPADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPAStone(on root: SCNNode) {
        if root.childNode(withName: "htKPAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPASoil(on root: SCNNode) {
        if root.childNode(withName: "htKPASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPACloth(on root: SCNNode) {
        if root.childNode(withName: "htKPACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPABase(on root: SCNNode) {
        if root.childNode(withName: "htKPABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
