import SceneKit
import UIKit

/// Soft HT SoftSetHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSetHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCESBlooms(on: root)
        addCESStems(on: root)
        addCESLeaves(on: root)
        addCESBees(on: root)
        addCESDew(on: root)
        addCESGrass(on: root)
        addCESButterfly(on: root)
        addCESStone(on: root)
        addCESSoil(on: root)
        addCESCloth(on: root)
        addCESBase(on: root)
        addCESShadow(on: root)
        polishSoftSetHammerMossCrestMaterials(on: root)
    }

    private static func addCESBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCESBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSetHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCESStems(on root: SCNNode) {
        if root.childNode(withName: "htCESStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSetHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCESLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCESLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSetHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCESBees(on root: SCNNode) {
        if root.childNode(withName: "htCESBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSetHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCESDew(on root: SCNNode) {
        if root.childNode(withName: "htCESDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSetHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCESGrass(on root: SCNNode) {
        if root.childNode(withName: "htCESGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSetHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCESButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCESButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSetHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCESStone(on root: SCNNode) {
        if root.childNode(withName: "htCESStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSetHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCESSoil(on root: SCNNode) {
        if root.childNode(withName: "htCESSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSetHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCESCloth(on root: SCNNode) {
        if root.childNode(withName: "htCESCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSetHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCESBase(on root: SCNNode) {
        if root.childNode(withName: "htCESBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSetHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCESShadow(on root: SCNNode) {
        if root.childNode(withName: "htCESShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCESShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSetHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSetHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
