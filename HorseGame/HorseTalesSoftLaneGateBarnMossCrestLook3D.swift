import SceneKit
import UIKit

/// Soft HT SoftLaneGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaneGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWRBlooms(on: root)
        addFWRStems(on: root)
        addFWRLeaves(on: root)
        addFWRBees(on: root)
        addFWRDew(on: root)
        addFWRGrass(on: root)
        addFWRButterfly(on: root)
        addFWRStone(on: root)
        addFWRSoil(on: root)
        addFWRCloth(on: root)
        addFWRBase(on: root)
        addFWRShadow(on: root)
        polishSoftLaneGateBarnMossCrestMaterials(on: root)
    }

    private static func addFWRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaneGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWRStems(on root: SCNNode) {
        if root.childNode(withName: "htFWRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaneGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaneGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWRBees(on root: SCNNode) {
        if root.childNode(withName: "htFWRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaneGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWRDew(on root: SCNNode) {
        if root.childNode(withName: "htFWRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaneGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaneGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaneGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWRStone(on root: SCNNode) {
        if root.childNode(withName: "htFWRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaneGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaneGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaneGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWRBase(on root: SCNNode) {
        if root.childNode(withName: "htFWRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaneGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaneGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaneGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
