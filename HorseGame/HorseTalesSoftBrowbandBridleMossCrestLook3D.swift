import SceneKit
import UIKit

/// Soft HT SoftBrowbandBridleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrowbandBridleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIRBlooms(on: root)
        addFIRStems(on: root)
        addFIRLeaves(on: root)
        addFIRBees(on: root)
        addFIRDew(on: root)
        addFIRGrass(on: root)
        addFIRButterfly(on: root)
        addFIRStone(on: root)
        addFIRSoil(on: root)
        addFIRCloth(on: root)
        addFIRBase(on: root)
        addFIRShadow(on: root)
        polishSoftBrowbandBridleMossCrestMaterials(on: root)
    }

    private static func addFIRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrowbandBridleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIRStems(on root: SCNNode) {
        if root.childNode(withName: "htFIRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrowbandBridleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrowbandBridleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIRBees(on root: SCNNode) {
        if root.childNode(withName: "htFIRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrowbandBridleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIRDew(on root: SCNNode) {
        if root.childNode(withName: "htFIRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrowbandBridleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrowbandBridleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrowbandBridleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIRStone(on root: SCNNode) {
        if root.childNode(withName: "htFIRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrowbandBridleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrowbandBridleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrowbandBridleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIRBase(on root: SCNNode) {
        if root.childNode(withName: "htFIRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrowbandBridleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrowbandBridleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrowbandBridleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
