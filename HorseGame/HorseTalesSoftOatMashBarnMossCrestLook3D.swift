import SceneKit
import UIKit

/// Soft HT SoftOatMashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOatMashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPRBlooms(on: root)
        addFPRStems(on: root)
        addFPRLeaves(on: root)
        addFPRBees(on: root)
        addFPRDew(on: root)
        addFPRGrass(on: root)
        addFPRButterfly(on: root)
        addFPRStone(on: root)
        addFPRSoil(on: root)
        addFPRCloth(on: root)
        addFPRBase(on: root)
        addFPRShadow(on: root)
        polishSoftOatMashBarnMossCrestMaterials(on: root)
    }

    private static func addFPRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOatMashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPRStems(on root: SCNNode) {
        if root.childNode(withName: "htFPRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOatMashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOatMashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPRBees(on root: SCNNode) {
        if root.childNode(withName: "htFPRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOatMashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPRDew(on root: SCNNode) {
        if root.childNode(withName: "htFPRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOatMashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOatMashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOatMashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPRStone(on root: SCNNode) {
        if root.childNode(withName: "htFPRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOatMashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOatMashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOatMashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPRBase(on root: SCNNode) {
        if root.childNode(withName: "htFPRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOatMashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOatMashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOatMashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
