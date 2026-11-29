import SceneKit
import UIKit

/// Soft HT SoftHayElevatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayElevatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBABlooms(on: root)
        addCBAStems(on: root)
        addCBALeaves(on: root)
        addCBABees(on: root)
        addCBADew(on: root)
        addCBAGrass(on: root)
        addCBAButterfly(on: root)
        addCBAStone(on: root)
        addCBASoil(on: root)
        addCBACloth(on: root)
        addCBABase(on: root)
        addCBAShadow(on: root)
        polishSoftHayElevatorMossCrestMaterials(on: root)
    }

    private static func addCBABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayElevatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBAStems(on root: SCNNode) {
        if root.childNode(withName: "htCBAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayElevatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayElevatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBABees(on root: SCNNode) {
        if root.childNode(withName: "htCBABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayElevatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBADew(on root: SCNNode) {
        if root.childNode(withName: "htCBADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayElevatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayElevatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayElevatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBAStone(on root: SCNNode) {
        if root.childNode(withName: "htCBAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayElevatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBASoil(on root: SCNNode) {
        if root.childNode(withName: "htCBASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayElevatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBACloth(on root: SCNNode) {
        if root.childNode(withName: "htCBACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayElevatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBABase(on root: SCNNode) {
        if root.childNode(withName: "htCBABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayElevatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayElevatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayElevatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
