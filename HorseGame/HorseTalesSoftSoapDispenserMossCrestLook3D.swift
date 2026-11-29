import SceneKit
import UIKit

/// Soft HT SoftSoapDispenserMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoapDispenserMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYQBlooms(on: root)
        addDYQStems(on: root)
        addDYQLeaves(on: root)
        addDYQBees(on: root)
        addDYQDew(on: root)
        addDYQGrass(on: root)
        addDYQButterfly(on: root)
        addDYQStone(on: root)
        addDYQSoil(on: root)
        addDYQCloth(on: root)
        addDYQBase(on: root)
        addDYQShadow(on: root)
        polishSoftSoapDispenserMossCrestMaterials(on: root)
    }

    private static func addDYQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoapDispenserMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYQStems(on root: SCNNode) {
        if root.childNode(withName: "htDYQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoapDispenserMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoapDispenserMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYQBees(on root: SCNNode) {
        if root.childNode(withName: "htDYQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoapDispenserMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYQDew(on root: SCNNode) {
        if root.childNode(withName: "htDYQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoapDispenserMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoapDispenserMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoapDispenserMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYQStone(on root: SCNNode) {
        if root.childNode(withName: "htDYQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoapDispenserMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoapDispenserMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoapDispenserMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYQBase(on root: SCNNode) {
        if root.childNode(withName: "htDYQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoapDispenserMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoapDispenserMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoapDispenserMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
