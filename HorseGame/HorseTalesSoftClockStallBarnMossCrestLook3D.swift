import SceneKit
import UIKit

/// Soft HT SoftClockStallBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClockStallBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRRBlooms(on: root)
        addFRRStems(on: root)
        addFRRLeaves(on: root)
        addFRRBees(on: root)
        addFRRDew(on: root)
        addFRRGrass(on: root)
        addFRRButterfly(on: root)
        addFRRStone(on: root)
        addFRRSoil(on: root)
        addFRRCloth(on: root)
        addFRRBase(on: root)
        addFRRShadow(on: root)
        polishSoftClockStallBarnMossCrestMaterials(on: root)
    }

    private static func addFRRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softClockStallBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRRStems(on root: SCNNode) {
        if root.childNode(withName: "htFRRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softClockStallBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softClockStallBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRRBees(on root: SCNNode) {
        if root.childNode(withName: "htFRRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softClockStallBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRRDew(on root: SCNNode) {
        if root.childNode(withName: "htFRRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softClockStallBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softClockStallBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softClockStallBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRRStone(on root: SCNNode) {
        if root.childNode(withName: "htFRRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softClockStallBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClockStallBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClockStallBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRRBase(on root: SCNNode) {
        if root.childNode(withName: "htFRRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClockStallBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClockStallBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClockStallBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
