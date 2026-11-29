import SceneKit
import UIKit

/// Soft HT SoftRedBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRboBlooms(on: root)
        addRboStems(on: root)
        addRboLeaves(on: root)
        addRboBees(on: root)
        addRboDew(on: root)
        addRboGrass(on: root)
        addRboButterfly(on: root)
        addRboStone(on: root)
        addRboSoil(on: root)
        addRboCloth(on: root)
        addRboBase(on: root)
        addRboShadow(on: root)
        polishSoftRedBoleteCrestMaterials(on: root)
    }

    private static func addRboBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRboBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRboStems(on root: SCNNode) {
        if root.childNode(withName: "htRboStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRboLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRboLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRboBees(on root: SCNNode) {
        if root.childNode(withName: "htRboBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRboDew(on root: SCNNode) {
        if root.childNode(withName: "htRboDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRboGrass(on root: SCNNode) {
        if root.childNode(withName: "htRboGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRboButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRboButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRboStone(on root: SCNNode) {
        if root.childNode(withName: "htRboStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRboSoil(on root: SCNNode) {
        if root.childNode(withName: "htRboSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRedBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRboCloth(on root: SCNNode) {
        if root.childNode(withName: "htRboCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRedBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRboBase(on root: SCNNode) {
        if root.childNode(withName: "htRboBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRedBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRboShadow(on root: SCNNode) {
        if root.childNode(withName: "htRboShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRboShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRedBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
