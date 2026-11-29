import SceneKit
import UIKit

/// Soft HT SoftEyeBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKESBlooms(on: root)
        addKESStems(on: root)
        addKESLeaves(on: root)
        addKESBees(on: root)
        addKESDew(on: root)
        addKESGrass(on: root)
        addKESButterfly(on: root)
        addKESStone(on: root)
        addKESSoil(on: root)
        addKESCloth(on: root)
        addKESBase(on: root)
        addKESShadow(on: root)
        polishSoftEyeBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKESBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKESBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKESStems(on root: SCNNode) {
        if root.childNode(withName: "htKESStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKESLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKESLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKESBees(on root: SCNNode) {
        if root.childNode(withName: "htKESBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKESDew(on root: SCNNode) {
        if root.childNode(withName: "htKESDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKESGrass(on root: SCNNode) {
        if root.childNode(withName: "htKESGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKESButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKESButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKESStone(on root: SCNNode) {
        if root.childNode(withName: "htKESStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKESSoil(on root: SCNNode) {
        if root.childNode(withName: "htKESSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEyeBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKESCloth(on root: SCNNode) {
        if root.childNode(withName: "htKESCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEyeBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKESBase(on root: SCNNode) {
        if root.childNode(withName: "htKESBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEyeBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKESShadow(on root: SCNNode) {
        if root.childNode(withName: "htKESShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKESShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEyeBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
