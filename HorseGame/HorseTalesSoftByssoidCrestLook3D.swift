import SceneKit
import UIKit

/// Soft HT SoftByssoidCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftByssoidCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZewBlooms(on: root)
        addZewStems(on: root)
        addZewLeaves(on: root)
        addZewBees(on: root)
        addZewDew(on: root)
        addZewGrass(on: root)
        addZewButterfly(on: root)
        addZewStone(on: root)
        addZewSoil(on: root)
        addZewCloth(on: root)
        addZewBase(on: root)
        addZewShadow(on: root)
        polishSoftByssoidCrestMaterials(on: root)
    }

    private static func addZewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softByssoidCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZewStems(on root: SCNNode) {
        if root.childNode(withName: "htZewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softByssoidCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softByssoidCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZewBees(on root: SCNNode) {
        if root.childNode(withName: "htZewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softByssoidCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZewDew(on root: SCNNode) {
        if root.childNode(withName: "htZewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softByssoidCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZewGrass(on root: SCNNode) {
        if root.childNode(withName: "htZewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softByssoidCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softByssoidCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZewStone(on root: SCNNode) {
        if root.childNode(withName: "htZewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softByssoidCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZewSoil(on root: SCNNode) {
        if root.childNode(withName: "htZewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softByssoidCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZewCloth(on root: SCNNode) {
        if root.childNode(withName: "htZewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softByssoidCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZewBase(on root: SCNNode) {
        if root.childNode(withName: "htZewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softByssoidCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZewShadow(on root: SCNNode) {
        if root.childNode(withName: "htZewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZewShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softByssoidCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftByssoidCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
