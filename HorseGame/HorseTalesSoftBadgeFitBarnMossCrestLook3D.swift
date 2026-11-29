import SceneKit
import UIKit

/// Soft HT SoftBadgeFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMSBlooms(on: root)
        addJMSStems(on: root)
        addJMSLeaves(on: root)
        addJMSBees(on: root)
        addJMSDew(on: root)
        addJMSGrass(on: root)
        addJMSButterfly(on: root)
        addJMSStone(on: root)
        addJMSSoil(on: root)
        addJMSCloth(on: root)
        addJMSBase(on: root)
        addJMSShadow(on: root)
        polishSoftBadgeFitBarnMossCrestMaterials(on: root)
    }

    private static func addJMSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMSStems(on root: SCNNode) {
        if root.childNode(withName: "htJMSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMSBees(on root: SCNNode) {
        if root.childNode(withName: "htJMSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMSDew(on root: SCNNode) {
        if root.childNode(withName: "htJMSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMSStone(on root: SCNNode) {
        if root.childNode(withName: "htJMSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMSBase(on root: SCNNode) {
        if root.childNode(withName: "htJMSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
