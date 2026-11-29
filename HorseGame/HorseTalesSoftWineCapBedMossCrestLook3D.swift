import SceneKit
import UIKit

/// Soft HT SoftWineCapBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWineCapBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPZBlooms(on: root)
        addDPZStems(on: root)
        addDPZLeaves(on: root)
        addDPZBees(on: root)
        addDPZDew(on: root)
        addDPZGrass(on: root)
        addDPZButterfly(on: root)
        addDPZStone(on: root)
        addDPZSoil(on: root)
        addDPZCloth(on: root)
        addDPZBase(on: root)
        addDPZShadow(on: root)
        polishSoftWineCapBedMossCrestMaterials(on: root)
    }

    private static func addDPZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWineCapBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPZStems(on root: SCNNode) {
        if root.childNode(withName: "htDPZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWineCapBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWineCapBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPZBees(on root: SCNNode) {
        if root.childNode(withName: "htDPZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWineCapBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPZDew(on root: SCNNode) {
        if root.childNode(withName: "htDPZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWineCapBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWineCapBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWineCapBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPZStone(on root: SCNNode) {
        if root.childNode(withName: "htDPZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWineCapBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWineCapBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWineCapBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPZBase(on root: SCNNode) {
        if root.childNode(withName: "htDPZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWineCapBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWineCapBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWineCapBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
