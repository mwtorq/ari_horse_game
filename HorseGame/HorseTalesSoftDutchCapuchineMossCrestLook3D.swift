import SceneKit
import UIKit

/// Soft HT SoftDutchCapuchineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDutchCapuchineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPRBlooms(on: root)
        addBPRStems(on: root)
        addBPRLeaves(on: root)
        addBPRBees(on: root)
        addBPRDew(on: root)
        addBPRGrass(on: root)
        addBPRButterfly(on: root)
        addBPRStone(on: root)
        addBPRSoil(on: root)
        addBPRCloth(on: root)
        addBPRBase(on: root)
        addBPRShadow(on: root)
        polishSoftDutchCapuchineMossCrestMaterials(on: root)
    }

    private static func addBPRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDutchCapuchineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPRStems(on root: SCNNode) {
        if root.childNode(withName: "htBPRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDutchCapuchineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDutchCapuchineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPRBees(on root: SCNNode) {
        if root.childNode(withName: "htBPRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDutchCapuchineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPRDew(on root: SCNNode) {
        if root.childNode(withName: "htBPRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDutchCapuchineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDutchCapuchineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDutchCapuchineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPRStone(on root: SCNNode) {
        if root.childNode(withName: "htBPRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDutchCapuchineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDutchCapuchineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDutchCapuchineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPRBase(on root: SCNNode) {
        if root.childNode(withName: "htBPRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDutchCapuchineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDutchCapuchineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDutchCapuchineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
