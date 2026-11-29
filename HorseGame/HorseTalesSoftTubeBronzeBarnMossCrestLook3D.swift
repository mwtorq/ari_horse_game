import SceneKit
import UIKit

/// Soft HT SoftTubeBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJREBlooms(on: root)
        addJREStems(on: root)
        addJRELeaves(on: root)
        addJREBees(on: root)
        addJREDew(on: root)
        addJREGrass(on: root)
        addJREButterfly(on: root)
        addJREStone(on: root)
        addJRESoil(on: root)
        addJRECloth(on: root)
        addJREBase(on: root)
        addJREShadow(on: root)
        polishSoftTubeBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJREBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJREBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJREBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJREStems(on root: SCNNode) {
        if root.childNode(withName: "htJREStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJREStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJREBees(on root: SCNNode) {
        if root.childNode(withName: "htJREBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJREBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJREDew(on root: SCNNode) {
        if root.childNode(withName: "htJREDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJREDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJREGrass(on root: SCNNode) {
        if root.childNode(withName: "htJREGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJREGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJREButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJREButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJREButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJREStone(on root: SCNNode) {
        if root.childNode(withName: "htJREStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJREStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRESoil(on root: SCNNode) {
        if root.childNode(withName: "htJRESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRECloth(on root: SCNNode) {
        if root.childNode(withName: "htJRECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJREBase(on root: SCNNode) {
        if root.childNode(withName: "htJREBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJREBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJREShadow(on root: SCNNode) {
        if root.childNode(withName: "htJREShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJREShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
