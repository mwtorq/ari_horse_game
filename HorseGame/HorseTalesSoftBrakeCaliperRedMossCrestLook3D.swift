import SceneKit
import UIKit

/// Soft HT SoftBrakeCaliperRedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrakeCaliperRedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQRBlooms(on: root)
        addEQRStems(on: root)
        addEQRLeaves(on: root)
        addEQRBees(on: root)
        addEQRDew(on: root)
        addEQRGrass(on: root)
        addEQRButterfly(on: root)
        addEQRStone(on: root)
        addEQRSoil(on: root)
        addEQRCloth(on: root)
        addEQRBase(on: root)
        addEQRShadow(on: root)
        polishSoftBrakeCaliperRedMossCrestMaterials(on: root)
    }

    private static func addEQRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrakeCaliperRedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQRStems(on root: SCNNode) {
        if root.childNode(withName: "htEQRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrakeCaliperRedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrakeCaliperRedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQRBees(on root: SCNNode) {
        if root.childNode(withName: "htEQRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrakeCaliperRedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQRDew(on root: SCNNode) {
        if root.childNode(withName: "htEQRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrakeCaliperRedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrakeCaliperRedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrakeCaliperRedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQRStone(on root: SCNNode) {
        if root.childNode(withName: "htEQRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrakeCaliperRedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrakeCaliperRedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrakeCaliperRedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQRBase(on root: SCNNode) {
        if root.childNode(withName: "htEQRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrakeCaliperRedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrakeCaliperRedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrakeCaliperRedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
