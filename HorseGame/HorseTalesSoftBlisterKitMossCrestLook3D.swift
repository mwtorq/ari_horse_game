import SceneKit
import UIKit

/// Soft HT SoftBlisterKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlisterKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFieBlooms(on: root)
        addFieStems(on: root)
        addFieLeaves(on: root)
        addFieBees(on: root)
        addFieDew(on: root)
        addFieGrass(on: root)
        addFieButterfly(on: root)
        addFieStone(on: root)
        addFieSoil(on: root)
        addFieCloth(on: root)
        addFieBase(on: root)
        addFieShadow(on: root)
        polishSoftBlisterKitMossCrestMaterials(on: root)
    }

    private static func addFieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlisterKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFieStems(on root: SCNNode) {
        if root.childNode(withName: "htFieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlisterKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlisterKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFieBees(on root: SCNNode) {
        if root.childNode(withName: "htFieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlisterKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFieDew(on root: SCNNode) {
        if root.childNode(withName: "htFieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlisterKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFieGrass(on root: SCNNode) {
        if root.childNode(withName: "htFieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlisterKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlisterKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFieStone(on root: SCNNode) {
        if root.childNode(withName: "htFieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlisterKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFieSoil(on root: SCNNode) {
        if root.childNode(withName: "htFieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlisterKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFieCloth(on root: SCNNode) {
        if root.childNode(withName: "htFieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlisterKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFieBase(on root: SCNNode) {
        if root.childNode(withName: "htFieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlisterKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFieShadow(on root: SCNNode) {
        if root.childNode(withName: "htFieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFieShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlisterKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlisterKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
