import SceneKit
import UIKit

/// Soft HT SoftSpurSoapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurSoapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBRBlooms(on: root)
        addIBRStems(on: root)
        addIBRLeaves(on: root)
        addIBRBees(on: root)
        addIBRDew(on: root)
        addIBRGrass(on: root)
        addIBRButterfly(on: root)
        addIBRStone(on: root)
        addIBRSoil(on: root)
        addIBRCloth(on: root)
        addIBRBase(on: root)
        addIBRShadow(on: root)
        polishSoftSpurSoapBarnMossCrestMaterials(on: root)
    }

    private static func addIBRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurSoapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBRStems(on root: SCNNode) {
        if root.childNode(withName: "htIBRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurSoapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurSoapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBRBees(on root: SCNNode) {
        if root.childNode(withName: "htIBRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurSoapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBRDew(on root: SCNNode) {
        if root.childNode(withName: "htIBRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurSoapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurSoapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurSoapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBRStone(on root: SCNNode) {
        if root.childNode(withName: "htIBRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurSoapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurSoapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurSoapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBRBase(on root: SCNNode) {
        if root.childNode(withName: "htIBRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurSoapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurSoapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurSoapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
