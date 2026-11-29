import SceneKit
import UIKit

/// Soft HT SoftFarrierPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNRBlooms(on: root)
        addHNRStems(on: root)
        addHNRLeaves(on: root)
        addHNRBees(on: root)
        addHNRDew(on: root)
        addHNRGrass(on: root)
        addHNRButterfly(on: root)
        addHNRStone(on: root)
        addHNRSoil(on: root)
        addHNRCloth(on: root)
        addHNRBase(on: root)
        addHNRShadow(on: root)
        polishSoftFarrierPunchMossCrestMaterials(on: root)
    }

    private static func addHNRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNRStems(on root: SCNNode) {
        if root.childNode(withName: "htHNRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNRBees(on root: SCNNode) {
        if root.childNode(withName: "htHNRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNRDew(on root: SCNNode) {
        if root.childNode(withName: "htHNRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNRStone(on root: SCNNode) {
        if root.childNode(withName: "htHNRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNRBase(on root: SCNNode) {
        if root.childNode(withName: "htHNRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
