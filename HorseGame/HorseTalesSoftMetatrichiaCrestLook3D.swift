import SceneKit
import UIKit

/// Soft HT SoftMetatrichiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMetatrichiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFiwBlooms(on: root)
        addFiwStems(on: root)
        addFiwLeaves(on: root)
        addFiwBees(on: root)
        addFiwDew(on: root)
        addFiwGrass(on: root)
        addFiwButterfly(on: root)
        addFiwStone(on: root)
        addFiwSoil(on: root)
        addFiwCloth(on: root)
        addFiwBase(on: root)
        addFiwShadow(on: root)
        polishSoftMetatrichiaCrestMaterials(on: root)
    }

    private static func addFiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMetatrichiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFiwStems(on root: SCNNode) {
        if root.childNode(withName: "htFiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMetatrichiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMetatrichiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFiwBees(on root: SCNNode) {
        if root.childNode(withName: "htFiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMetatrichiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFiwDew(on root: SCNNode) {
        if root.childNode(withName: "htFiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMetatrichiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htFiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMetatrichiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMetatrichiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFiwStone(on root: SCNNode) {
        if root.childNode(withName: "htFiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMetatrichiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htFiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMetatrichiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htFiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMetatrichiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFiwBase(on root: SCNNode) {
        if root.childNode(withName: "htFiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMetatrichiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htFiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMetatrichiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMetatrichiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
