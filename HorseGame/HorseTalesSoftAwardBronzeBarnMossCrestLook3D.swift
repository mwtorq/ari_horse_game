import SceneKit
import UIKit

/// Soft HT SoftAwardBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZYBlooms(on: root)
        addIZYStems(on: root)
        addIZYLeaves(on: root)
        addIZYBees(on: root)
        addIZYDew(on: root)
        addIZYGrass(on: root)
        addIZYButterfly(on: root)
        addIZYStone(on: root)
        addIZYSoil(on: root)
        addIZYCloth(on: root)
        addIZYBase(on: root)
        addIZYShadow(on: root)
        polishSoftAwardBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addIZYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZYStems(on root: SCNNode) {
        if root.childNode(withName: "htIZYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZYBees(on root: SCNNode) {
        if root.childNode(withName: "htIZYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZYDew(on root: SCNNode) {
        if root.childNode(withName: "htIZYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZYStone(on root: SCNNode) {
        if root.childNode(withName: "htIZYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZYBase(on root: SCNNode) {
        if root.childNode(withName: "htIZYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
