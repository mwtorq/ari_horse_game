import SceneKit
import UIKit

/// Soft HT SoftBandClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMSBlooms(on: root)
        addKMSStems(on: root)
        addKMSLeaves(on: root)
        addKMSBees(on: root)
        addKMSDew(on: root)
        addKMSGrass(on: root)
        addKMSButterfly(on: root)
        addKMSStone(on: root)
        addKMSSoil(on: root)
        addKMSCloth(on: root)
        addKMSBase(on: root)
        addKMSShadow(on: root)
        polishSoftBandClockBarnMossCrestMaterials(on: root)
    }

    private static func addKMSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMSStems(on root: SCNNode) {
        if root.childNode(withName: "htKMSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMSBees(on root: SCNNode) {
        if root.childNode(withName: "htKMSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMSDew(on root: SCNNode) {
        if root.childNode(withName: "htKMSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMSStone(on root: SCNNode) {
        if root.childNode(withName: "htKMSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMSBase(on root: SCNNode) {
        if root.childNode(withName: "htKMSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
