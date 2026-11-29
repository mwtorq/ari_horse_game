import SceneKit
import UIKit

/// Soft HT SoftCertificateFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIFBlooms(on: root)
        addJIFStems(on: root)
        addJIFLeaves(on: root)
        addJIFBees(on: root)
        addJIFDew(on: root)
        addJIFGrass(on: root)
        addJIFButterfly(on: root)
        addJIFStone(on: root)
        addJIFSoil(on: root)
        addJIFCloth(on: root)
        addJIFBase(on: root)
        addJIFShadow(on: root)
        polishSoftCertificateFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJIFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIFStems(on root: SCNNode) {
        if root.childNode(withName: "htJIFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIFBees(on root: SCNNode) {
        if root.childNode(withName: "htJIFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIFDew(on root: SCNNode) {
        if root.childNode(withName: "htJIFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIFStone(on root: SCNNode) {
        if root.childNode(withName: "htJIFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIFBase(on root: SCNNode) {
        if root.childNode(withName: "htJIFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
