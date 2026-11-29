import SceneKit
import UIKit

/// Soft HT SoftWheelChockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelChockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECIBlooms(on: root)
        addECIStems(on: root)
        addECILeaves(on: root)
        addECIBees(on: root)
        addECIDew(on: root)
        addECIGrass(on: root)
        addECIButterfly(on: root)
        addECIStone(on: root)
        addECISoil(on: root)
        addECICloth(on: root)
        addECIBase(on: root)
        addECIShadow(on: root)
        polishSoftWheelChockMossCrestMaterials(on: root)
    }

    private static func addECIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelChockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECIStems(on root: SCNNode) {
        if root.childNode(withName: "htECIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelChockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECILeaves(on root: SCNNode) {
        if root.childNode(withName: "htECILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelChockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECIBees(on root: SCNNode) {
        if root.childNode(withName: "htECIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelChockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECIDew(on root: SCNNode) {
        if root.childNode(withName: "htECIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelChockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECIGrass(on root: SCNNode) {
        if root.childNode(withName: "htECIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelChockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelChockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECIStone(on root: SCNNode) {
        if root.childNode(withName: "htECIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelChockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECISoil(on root: SCNNode) {
        if root.childNode(withName: "htECISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWheelChockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECICloth(on root: SCNNode) {
        if root.childNode(withName: "htECICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWheelChockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECIBase(on root: SCNNode) {
        if root.childNode(withName: "htECIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWheelChockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECIShadow(on root: SCNNode) {
        if root.childNode(withName: "htECIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWheelChockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelChockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
