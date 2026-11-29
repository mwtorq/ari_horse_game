import SceneKit
import UIKit

/// Soft HT SoftXRayCassetteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXRayCassetteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGOBlooms(on: root)
        addGGOStems(on: root)
        addGGOLeaves(on: root)
        addGGOBees(on: root)
        addGGODew(on: root)
        addGGOGrass(on: root)
        addGGOButterfly(on: root)
        addGGOStone(on: root)
        addGGOSoil(on: root)
        addGGOCloth(on: root)
        addGGOBase(on: root)
        addGGOShadow(on: root)
        polishSoftXRayCassetteMossCrestMaterials(on: root)
    }

    private static func addGGOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softXRayCassetteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGOStems(on root: SCNNode) {
        if root.childNode(withName: "htGGOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softXRayCassetteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softXRayCassetteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGOBees(on root: SCNNode) {
        if root.childNode(withName: "htGGOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softXRayCassetteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGODew(on root: SCNNode) {
        if root.childNode(withName: "htGGODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softXRayCassetteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softXRayCassetteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softXRayCassetteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGOStone(on root: SCNNode) {
        if root.childNode(withName: "htGGOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softXRayCassetteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXRayCassetteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXRayCassetteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGOBase(on root: SCNNode) {
        if root.childNode(withName: "htGGOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXRayCassetteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXRayCassetteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXRayCassetteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
