import SceneKit
import UIKit

/// Soft HT SoftCertificateMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIGBlooms(on: root)
        addJIGStems(on: root)
        addJIGLeaves(on: root)
        addJIGBees(on: root)
        addJIGDew(on: root)
        addJIGGrass(on: root)
        addJIGButterfly(on: root)
        addJIGStone(on: root)
        addJIGSoil(on: root)
        addJIGCloth(on: root)
        addJIGBase(on: root)
        addJIGShadow(on: root)
        polishSoftCertificateMountBarnMossCrestMaterials(on: root)
    }

    private static func addJIGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIGStems(on root: SCNNode) {
        if root.childNode(withName: "htJIGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIGBees(on root: SCNNode) {
        if root.childNode(withName: "htJIGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIGDew(on root: SCNNode) {
        if root.childNode(withName: "htJIGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIGStone(on root: SCNNode) {
        if root.childNode(withName: "htJIGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificateMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificateMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIGBase(on root: SCNNode) {
        if root.childNode(withName: "htJIGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificateMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificateMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
