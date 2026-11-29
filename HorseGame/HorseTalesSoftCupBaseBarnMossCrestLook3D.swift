import SceneKit
import UIKit

/// Soft HT SoftCupBaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupBaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDIBlooms(on: root)
        addJDIStems(on: root)
        addJDILeaves(on: root)
        addJDIBees(on: root)
        addJDIDew(on: root)
        addJDIGrass(on: root)
        addJDIButterfly(on: root)
        addJDIStone(on: root)
        addJDISoil(on: root)
        addJDICloth(on: root)
        addJDIBase(on: root)
        addJDIShadow(on: root)
        polishSoftCupBaseBarnMossCrestMaterials(on: root)
    }

    private static func addJDIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupBaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDIStems(on root: SCNNode) {
        if root.childNode(withName: "htJDIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupBaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupBaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDIBees(on root: SCNNode) {
        if root.childNode(withName: "htJDIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupBaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDIDew(on root: SCNNode) {
        if root.childNode(withName: "htJDIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupBaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupBaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupBaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDIStone(on root: SCNNode) {
        if root.childNode(withName: "htJDIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupBaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDISoil(on root: SCNNode) {
        if root.childNode(withName: "htJDISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupBaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDICloth(on root: SCNNode) {
        if root.childNode(withName: "htJDICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupBaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDIBase(on root: SCNNode) {
        if root.childNode(withName: "htJDIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupBaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupBaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupBaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
