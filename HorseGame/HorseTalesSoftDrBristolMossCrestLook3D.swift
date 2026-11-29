import SceneKit
import UIKit

/// Soft HT SoftDrBristolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrBristolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWZBlooms(on: root)
        addAWZStems(on: root)
        addAWZLeaves(on: root)
        addAWZBees(on: root)
        addAWZDew(on: root)
        addAWZGrass(on: root)
        addAWZButterfly(on: root)
        addAWZStone(on: root)
        addAWZSoil(on: root)
        addAWZCloth(on: root)
        addAWZBase(on: root)
        addAWZShadow(on: root)
        polishSoftDrBristolMossCrestMaterials(on: root)
    }

    private static func addAWZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrBristolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWZStems(on root: SCNNode) {
        if root.childNode(withName: "htAWZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrBristolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrBristolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWZBees(on root: SCNNode) {
        if root.childNode(withName: "htAWZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrBristolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWZDew(on root: SCNNode) {
        if root.childNode(withName: "htAWZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrBristolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrBristolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrBristolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWZStone(on root: SCNNode) {
        if root.childNode(withName: "htAWZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrBristolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrBristolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrBristolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWZBase(on root: SCNNode) {
        if root.childNode(withName: "htAWZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrBristolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWZShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrBristolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrBristolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
