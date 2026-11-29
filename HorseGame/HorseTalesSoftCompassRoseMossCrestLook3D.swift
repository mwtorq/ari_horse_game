import SceneKit
import UIKit

/// Soft HT SoftCompassRoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompassRoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCkoBlooms(on: root)
        addCkoStems(on: root)
        addCkoLeaves(on: root)
        addCkoBees(on: root)
        addCkoDew(on: root)
        addCkoGrass(on: root)
        addCkoButterfly(on: root)
        addCkoStone(on: root)
        addCkoSoil(on: root)
        addCkoCloth(on: root)
        addCkoBase(on: root)
        addCkoShadow(on: root)
        polishSoftCompassRoseMossCrestMaterials(on: root)
    }

    private static func addCkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompassRoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkoStems(on root: SCNNode) {
        if root.childNode(withName: "htCkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompassRoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompassRoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCkoBees(on root: SCNNode) {
        if root.childNode(withName: "htCkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompassRoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkoDew(on root: SCNNode) {
        if root.childNode(withName: "htCkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompassRoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htCkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompassRoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompassRoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkoStone(on root: SCNNode) {
        if root.childNode(withName: "htCkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompassRoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htCkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompassRoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htCkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompassRoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkoBase(on root: SCNNode) {
        if root.childNode(withName: "htCkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompassRoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htCkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkoShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompassRoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompassRoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
