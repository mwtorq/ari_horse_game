import SceneKit
import UIKit

/// Soft HT SoftBarnBrickAisleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnBrickAisleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOSBlooms(on: root)
        addGOSStems(on: root)
        addGOSLeaves(on: root)
        addGOSBees(on: root)
        addGOSDew(on: root)
        addGOSGrass(on: root)
        addGOSButterfly(on: root)
        addGOSStone(on: root)
        addGOSSoil(on: root)
        addGOSCloth(on: root)
        addGOSBase(on: root)
        addGOSShadow(on: root)
        polishSoftBarnBrickAisleMossCrestMaterials(on: root)
    }

    private static func addGOSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnBrickAisleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOSStems(on root: SCNNode) {
        if root.childNode(withName: "htGOSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnBrickAisleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnBrickAisleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOSBees(on root: SCNNode) {
        if root.childNode(withName: "htGOSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnBrickAisleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOSDew(on root: SCNNode) {
        if root.childNode(withName: "htGOSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnBrickAisleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnBrickAisleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnBrickAisleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOSStone(on root: SCNNode) {
        if root.childNode(withName: "htGOSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnBrickAisleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnBrickAisleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnBrickAisleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOSBase(on root: SCNNode) {
        if root.childNode(withName: "htGOSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnBrickAisleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnBrickAisleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnBrickAisleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
